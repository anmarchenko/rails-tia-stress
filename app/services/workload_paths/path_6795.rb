# frozen_string_literal: true

module WorkloadPaths
  class Path6795
    INDEX = 6795
    MODEL_OFFSETS = [157, 110, 190, 146, 93, 23, 194, 196, 112, 63, 137].freeze
    SALT = 23891
    SHIFT = 20
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6795-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
