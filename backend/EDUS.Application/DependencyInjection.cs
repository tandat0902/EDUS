//// (c) 2026 EDUS Co.,Ltd.

//using FluentValidation;
//using MediatR;
//using Microsoft.Extensions.DependencyInjection;
//using System.Reflection;

//namespace EDUS.Application;

//public static class DependencyInjection
//{
//	public static IServiceCollection AddApplication(
//		this IServiceCollection services)
//	{
//		services.AddMediatR(cfg =>
//			cfg.RegisterServicesFromAssembly(Assembly.GetExecutingAssembly()));

//		services.AddAutoMapper(Assembly.GetExecutingAssembly());

//		services.AddValidatorsFromAssembly(Assembly.GetExecutingAssembly());

//		return services;
//	}
//}
