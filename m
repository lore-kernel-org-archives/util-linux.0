Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894137;
	b=VRe8gXmlXd/PicexLt94dZryZQOANttYu5yytCD+j7M1NVH8Co0jJWuITg612cmuUcx8
	 GfyLxI61pctvlK0puH0vcr9gWAUBRVoG5iktTgMAGgkpo/qYT39OlKPQqtSm9lTEnQGpW
	 co2gPccz3PD+uvlLgjamrdDbL10QMKt3LTQVQBhXXuK0LXBAm4ZAQ4WLPRUpxDM6mfeH7
	 ah0gZAy/WJ1jEGI9QZ+DvwRyFHiCfhP3Jdf67K1oH8XCk+fZuhf82+3ntWk73g0h2Jguf
	 sIMEuWL5tIfRM85l3iOPTFAgvHENS7NpMePAS3yLprCcPfWbQTqmj3xkZ4qCKCJ/+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894137;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Debian-User;
	bh=iSkyy1VoWBiLJ6KU5g4OozZ7Qzo6JSbR5ZfL50AClu0=;
	b=jUOT3Es5+Tbi7uwBheoyVBka0jz5k5Ttdiz2mqsnNtxzzV2grTSQVO994zseld2lhWq0
	 z9uutZstI2cBL4t9jnFagLWfyJ3SFbqLyD1YCGBPVXukFTrPP+GGGJyy9xYQC4peIdQz4
	 At9mwgQJZMe14xEMVVEWD5v4aywpDlpTTqQj7f+SElO2/d7LEl3/dgLPVYrt/6mmU2qo0
	 4JQLggs8VwEp+M+xG9NQlO3ZR4MoTwsn1BgpElHeizm0EkfveLhS01bdp5ND1Dh38JCz3
	 EDVzfJ4UizJP/78vgZba70ti6NPUfFGU0hOlQR/LBOi5PyR0blepSh20t9aaolQjzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ZaQXUbpB;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA287606A336
	for <util-linux@vger.kernel.org>; Thu, 10 Dec 2026 09:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA287606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ZaQXUbpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:To:From:Date:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:References;
	bh=iSkyy1VoWBiLJ6KU5g4OozZ7Qzo6JSbR5ZfL50AClu0=; b=ZaQXUbpBAjtxR7lo5fMIJffLnL
	KNOxwOR224jSOyG6UnzGZOrTVZMTDqBTCCQBu65RVweERmOGZ9A8xsFTafhjdaE7njdkib5o/1RGx
	KCnJuoJWLbc9gz5Dja0V98LI91FbiP30fDNY+A083wnfzP+Ymr7swu2S/CoX63CHzbGpjs7SdLoPt
	UfK7uSFPMTMO1NhaySSfNG8fKyKtHrTfnzNu199QyQhSNe12Zb9hLshBDh+eSmO8FB9WSDCJ+9PA5
	6SebYLhAMpgnei7uF+xnuWlkj13faSfaX3OgasGfA6nf4ARoJNOHp59AHTjWS0KyNBQCnhiBwnTLZ
	PIwKmG8Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <zeha@debian.org>)
	id 1xbaFS-000QZY-29;
	Thu, 10 Dec 2026 09:15:34 +0000
Date: Thu, 10 Dec 2026 10:15:32 +0100
From: Chris Hofstaedtler <zeha@debian.org>
To: Simon Richter <sjr@debian.org>, 1156972@bugs.debian.org,
	util-linux@vger.kernel.org, masatake@gmail.com
Subject: Re: Bug#1156972: tests fail if fd 3 is already open
Message-ID: <axpttLCdnAEmpZOy@per.namespace.at>
X-Mailing-List: util-linux@vger.kernel.org
List-Id: <util-linux.vger.kernel.org>
List-Post: <mailto:util-linux@vger.kernel.org>
List-Help: <mailto:util-linux+help@vger.kernel.org>
List-Subscribe: <mailto:util-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:util-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:util-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179689250051.77535.17553503416439555513.reportbug@simon>
X-Debian-User: zeha

Hi Masatake et al,

On Thu, Dec 10, 2026 at 05:48:20PM +0900, Simon Richter wrote:
> Package: util-linux
> Version: 2.38.1-5+deb12u4
> Severity: minor

> I've tried to build the package with a flock(2) lock held, which led to
> an error from the testsuite, as the lsfd/mkfds-rw-character-device and
> lsfd/mkfds-symlink tests assume that the file they open will be file
> descriptor 3.
> 
> This is probably annoying to fix properly.

Right. Maybe this situation could be detected situation and the 
tests could skip be skipped?

Unfortunately the Debian Policy does not make any guarantees 
regarding file descriptors :-\

Best,
Chris
