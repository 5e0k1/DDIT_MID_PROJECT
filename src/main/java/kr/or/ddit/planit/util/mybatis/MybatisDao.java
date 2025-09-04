package kr.or.ddit.planit.util.mybatis;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

public class MybatisDao {

	public <T> List<T> selectList(String statement) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			return session.selectList(statement);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public <T> List<T> selectList(String statement, Object param) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			return session.selectList(statement, param);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public <T> T selectOne(String statement) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			return session.selectOne(statement);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public <T> T selectOne(String statement, Object param) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			return session.selectOne(statement, param);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public int update(String statement) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			int result = session.update(statement);
			session.commit();
			return result;
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}

	public int update(String statement, Object param) {
		try (SqlSession session = MybatisUtil.getInstance(true)) {
			int result = session.update(statement, param);
			session.commit();
			return result;
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
}
