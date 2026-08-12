# frozen_string_literal: true

module WorkloadPaths
  class Path6400
    INDEX = 6400
    MODEL_OFFSETS = [49, 25, 188, 107, 135, 112, 140, 78, 199, 75, 146].freeze
    SALT = 94316
    SHIFT = 17
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6400-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
