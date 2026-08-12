# frozen_string_literal: true

module WorkloadPaths
  class Path0573
    INDEX = 573
    MODEL_OFFSETS = [107, 33, 78, 172, 9, 37, 62, 89, 151, 178, 95].freeze
    SALT = 62046
    SHIFT = 17
    WINDOW = 3
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0573-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
