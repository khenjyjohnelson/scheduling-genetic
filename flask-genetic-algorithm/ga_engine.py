"""
Genetic Algorithm Engine
========================
Pure Python implementation of a Genetic Algorithm.
Maximizes f(x) = -x² + 14x - 13
Optimal solution: x = 7, f(7) = 36

Supports configurable parameters and returns full generation history
for visualization.
"""

import random
from typing import List, Dict, Any


# ============================================
# FITNESS FUNCTION
# f(x) = -x² + 14x - 13
# ============================================
def fitness_function(x: int) -> float:
    return -(x ** 2) + (14 * x) - 13


# ============================================
# ENCODING / DECODING
# ============================================
def generate_chromosome(length: int) -> List[int]:
    return [random.randint(0, 1) for _ in range(length)]


def decode_chromosome(chromosome: List[int]) -> int:
    binary_string = ''.join(map(str, chromosome))
    return int(binary_string, 2)


# ============================================
# INDIVIDUAL CREATION
# ============================================
def create_individual(chromosome_length: int) -> Dict[str, Any]:
    chromosome = generate_chromosome(chromosome_length)
    x = decode_chromosome(chromosome)
    fitness = fitness_function(x)
    return {
        "chromosome": chromosome,
        "x": x,
        "fitness": fitness
    }


# ============================================
# INITIAL POPULATION
# ============================================
def initialize_population(pop_size: int, chromosome_length: int) -> List[Dict]:
    return [create_individual(chromosome_length) for _ in range(pop_size)]


# ============================================
# SELECTION METHODS
# ============================================
def elitism_selection(population: List[Dict], count: int) -> List[Dict]:
    """Keep the top `count` individuals."""
    sorted_pop = sorted(population, key=lambda ind: ind["fitness"], reverse=True)
    return sorted_pop[:count]


def roulette_wheel_selection(population: List[Dict]) -> Dict:
    """
    NOT USED in current application based on thesis.
    Kept as an alternative selection method for reference.
    Fitness-proportionate selection (handles negative fitness by shifting).
    """
    min_fitness = min(ind["fitness"] for ind in population)
    shift = abs(min_fitness) + 1 if min_fitness <= 0 else 0
    total = sum(ind["fitness"] + shift for ind in population)
    if total == 0:
        return random.choice(population)
    pick = random.uniform(0, total)
    current = 0
    for ind in population:
        current += ind["fitness"] + shift
        if current >= pick:
            return ind
    return population[-1]


def tournament_selection(population: List[Dict], tournament_size: int = 3) -> Dict:
    """
    USED METHOD based on thesis.
    Select the best individual from a random tournament.
    """
    tournament = random.sample(population, min(tournament_size, len(population)))
    return max(tournament, key=lambda ind: ind["fitness"])


# ============================================
# ONE-POINT CROSSOVER
# ============================================
def crossover(parent1: Dict, parent2: Dict, crossover_rate: float, chromosome_length: int):
    if random.random() > crossover_rate:
        return parent1["chromosome"][:], parent2["chromosome"][:]

    cut_point = random.randint(1, chromosome_length - 1)
    child1 = parent1["chromosome"][:cut_point] + parent2["chromosome"][cut_point:]
    child2 = parent2["chromosome"][:cut_point] + parent1["chromosome"][cut_point:]
    return child1, child2


# ============================================
# MUTATION
# ============================================
def mutate(chromosome: List[int], mutation_rate: float) -> List[int]:
    mutated = chromosome[:]
    for i in range(len(mutated)):
        if random.random() < mutation_rate:
            mutated[i] = 1 - mutated[i]
    return mutated


# ============================================
# REPRODUCE (create offspring)
# ============================================
def reproduce(population: List[Dict], pop_size: int, crossover_rate: float,
              mutation_rate: float, chromosome_length: int,
              selection_method: str = "tournament") -> List[Dict]:
    offspring = []

    # Choose selection function
    select = {
        "roulette": roulette_wheel_selection,
        "tournament": lambda pop: tournament_selection(pop, 3),
    }.get(selection_method, lambda pop: tournament_selection(pop, 3))

    while len(offspring) < pop_size:
        parent1 = select(population)
        parent2 = select(population)
        child1_chromo, child2_chromo = crossover(parent1, parent2, crossover_rate, chromosome_length)
        child1_chromo = mutate(child1_chromo, mutation_rate)
        child2_chromo = mutate(child2_chromo, mutation_rate)

        for chromo in [child1_chromo, child2_chromo]:
            if len(offspring) < pop_size:
                x = decode_chromosome(chromo)
                offspring.append({
                    "chromosome": chromo,
                    "x": x,
                    "fitness": fitness_function(x)
                })
    return offspring


# ============================================
# MAIN GENETIC ALGORITHM
# ============================================
def run_genetic_algorithm(
    population_size: int = 6,
    chromosome_length: int = 4,
    generations: int = 20,
    crossover_rate: float = 0.7,
    mutation_rate: float = 0.1,
    selection_method: str = "tournament",
    elitism_count: int = 2
) -> Dict[str, Any]:
    """
    Run the GA and return detailed generation-by-generation results.
    """
    population = initialize_population(population_size, chromosome_length)
    history = []

    for generation in range(generations):
        # Record snapshot of entire population for this generation
        population_snapshot = []
        for ind in population:
            population_snapshot.append({
                "chromosome": ''.join(map(str, ind["chromosome"])),
                "x": ind["x"],
                "fitness": ind["fitness"]
            })

        # Elitism: preserve top individuals
        elites = elitism_selection(population, elitism_count)

        # Create offspring
        offspring = reproduce(
            population, population_size - elitism_count,
            crossover_rate, mutation_rate, chromosome_length,
            selection_method
        )

        # Combine elites + offspring
        population = [
            {
                "chromosome": e["chromosome"][:],
                "x": e["x"],
                "fitness": e["fitness"]
            } for e in elites
        ] + offspring

        # Find best in current generation
        best = max(population, key=lambda ind: ind["fitness"])

        # Stats
        avg_fitness = sum(ind["fitness"] for ind in population) / len(population)
        worst = min(population, key=lambda ind: ind["fitness"])

        history.append({
            "generation": generation + 1,
            "best_chromosome": ''.join(map(str, best["chromosome"])),
            "best_x": best["x"],
            "best_fitness": best["fitness"],
            "avg_fitness": round(avg_fitness, 2),
            "worst_fitness": worst["fitness"],
            "population": population_snapshot
        })

    best_overall = max(population, key=lambda ind: ind["fitness"])

    return {
        "config": {
            "population_size": population_size,
            "chromosome_length": chromosome_length,
            "generations": generations,
            "crossover_rate": crossover_rate,
            "mutation_rate": mutation_rate,
            "selection_method": selection_method,
            "elitism_count": elitism_count,
            "fitness_function": "f(x) = -x² + 14x - 13",
            "optimal_x": 7,
            "optimal_fitness": 36,
            "x_range": f"0 to {2**chromosome_length - 1}"
        },
        "best_solution": {
            "chromosome": ''.join(map(str, best_overall["chromosome"])),
            "x": best_overall["x"],
            "fitness": best_overall["fitness"]
        },
        "history": history
    }
