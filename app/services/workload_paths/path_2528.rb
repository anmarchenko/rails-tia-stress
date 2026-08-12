# frozen_string_literal: true

module WorkloadPaths
  class Path2528
    INDEX = 2528
    MODEL_OFFSETS = [5, 54, 11, 166, 31, 53, 127, 185, 134, 133, 91].freeze
    SALT = 87807
    SHIFT = 10
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2528-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
