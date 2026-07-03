//// (c) 2026 W2 Co.,Ltd.

//using EDUS.Application.Common.Interfaces;
//using EDUS.Infrastructure.Persistence;
//using EDUS.Infrastructure.Services;
//using Microsoft.EntityFrameworkCore;
//using Microsoft.Extensions.Configuration;
//using Microsoft.Extensions.DependencyInjection;

//namespace EDUS.Infrastructure;

//public static class DependencyInjection
//{
//	public static IServiceCollection AddInfrastructure(
//		this IServiceCollection services,
//		IConfiguration configuration)
//	{
//		// DbContext
//		services.AddDbContext<ApplicationDbContext>(options =>
//			options.UseSqlServer(
//				configuration.GetConnectionString("DefaultConnection")));

//		// Repository
//		services.AddScoped<IApplicationDbContext, ApplicationDbContext>();

//		// Services
//		services.AddScoped<IDateTimeService, DateTimeService>();
//		services.AddScoped<IEmailService, EmailService>();
//		services.AddScoped<IJwtService, JwtService>();

//		return services;
//	}
//}
