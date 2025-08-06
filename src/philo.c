#include "philo.h"

int	main(int argc, char **argv)
{
	if (check_error(argc, argv) == 1)
		return (1);
	if (get_data(argc, argv) == 1)
		return (1);
	return (0);
}
