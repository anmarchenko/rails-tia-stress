# frozen_string_literal: true

module WorkloadPaths
  class Path1551
    INDEX = 1551
    MODEL_OFFSETS = [121, 7, 150, 20, 192, 109, 97, 0, 112, 111].freeze
    SALT = 81155
    SHIFT = 18
    WINDOW = 5
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1551-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
