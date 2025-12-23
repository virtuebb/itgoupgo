package com.itgoupgo.community.common.aop;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * 성능 측정을 위한 AOP 클래스
 * Service 계층의 메서드 실행 시간을 측정하고 로깅합니다.
 */
@Aspect
@Component
public class PerformanceLoggingAspect {
	
	private static final Logger logger = LoggerFactory.getLogger(PerformanceLoggingAspect.class);
	
	/**
	 * Service 계층의 모든 public 메서드 실행 시간을 측정
	 * @param joinPoint 프록시되는 메서드 정보
	 * @return 메서드 실행 결과
	 * @throws Throwable
	 */
	@Around("execution(public * com.itgoupgo.community..service.*Service.*(..))")
	public Object measureExecutionTime(ProceedingJoinPoint joinPoint) throws Throwable {
		String methodName = joinPoint.getSignature().getName();
		String className = joinPoint.getTarget().getClass().getSimpleName();
		
		// 메서드 실행 전 시간 기록
		long startTime = System.currentTimeMillis();
		
		try {
			// 실제 메서드 실행
			Object result = joinPoint.proceed();
			
			// 메서드 실행 후 시간 기록
			long endTime = System.currentTimeMillis();
			long executionTime = endTime - startTime;
			
			// 실행 시간 로깅
			logger.info("[성능측정] {}#{} 실행 시간: {}ms", className, methodName, executionTime);
			
			return result;
		} catch (Throwable throwable) {
			// 예외 발생 시에도 실행 시간 기록
			long endTime = System.currentTimeMillis();
			long executionTime = endTime - startTime;
			logger.error("[성능측정] {}#{} 실행 시간(예외발생): {}ms, 에러: {}", 
					className, methodName, executionTime, throwable.getMessage());
			throw throwable;
		}
	}
	
	/**
	 * 메인 페이지 조회 성능 측정 (더 상세한 로깅)
	 * selectRecentPostList와 selectHotPostsAllBoardsToday 메서드 전용
	 */
	@Around("execution(public * com.itgoupgo.community.main.model.service.MainService.select*(..))")
	public Object measureMainPagePerformance(ProceedingJoinPoint joinPoint) throws Throwable {
		String methodName = joinPoint.getSignature().getName();
		
		// 메서드 실행 전 시간 기록
		long startTime = System.currentTimeMillis();
		
		try {
			// 실제 메서드 실행
			Object result = joinPoint.proceed();
			
			// 메서드 실행 후 시간 기록
			long endTime = System.currentTimeMillis();
			long executionTime = endTime - startTime;
			
			// 메인 페이지 관련 메서드는 더 상세하게 로깅
			if (result instanceof java.util.List) {
				java.util.List<?> resultList = (java.util.List<?>) result;
				logger.info("[메인페이지성능] MainService#{} 실행 시간: {}ms | 결과 데이터: {}개", 
						methodName, executionTime, resultList.size());
			} else {
				logger.info("[메인페이지성능] MainService#{} 실행 시간: {}ms", methodName, executionTime);
			}
			
			return result;
		} catch (Throwable throwable) {
			// 예외 발생 시
			long endTime = System.currentTimeMillis();
			long executionTime = endTime - startTime;
			logger.error("[메인페이지성능] MainService#{} 실행 시간(예외발생): {}ms, 에러: {}", 
					methodName, executionTime, throwable.getMessage());
			throw throwable;
		}
	}
}
