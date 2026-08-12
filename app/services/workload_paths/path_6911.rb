# frozen_string_literal: true

module WorkloadPaths
  class Path6911
    INDEX = 6911
    MODEL_OFFSETS = [90, 100, 11, 85, 29, 30, 47, 110, 79, 140, 45, 178].freeze
    SALT = 94992
    SHIFT = 22
    WINDOW = 5
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6911-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
