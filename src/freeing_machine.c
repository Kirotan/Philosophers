#include "philo.h"

void	freeing_machine_loop(t_philo *philo, int i)
{
	while (i > 1)
	{
		pthread_mutex_destroy(philo[i].own_fork);
		free(philo[i].own_fork);
		i--;
	}
	free(philo[i - 1].own_fork);
	pthread_mutex_destroy(philo->data->is_it_dead);
	pthread_mutex_destroy(philo->data->write_dead);
	free(philo->data->is_it_dead);
	free(philo->data->write_dead);
	free(philo);
}

void	freeing_machine(t_philo *philo)
{
	int	i;

	i = 0;
	while (i < philo->data->nb_philo)
	{
		pthread_mutex_destroy(philo[i].own_fork);
		free(philo[i].own_fork);
		i++;
	}
	pthread_mutex_destroy(philo->data->is_it_dead);
	pthread_mutex_destroy(philo->data->write_dead);
	free(philo->data->is_it_dead);
	free(philo->data->write_dead);
	free(philo);
}
