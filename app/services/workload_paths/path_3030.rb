# frozen_string_literal: true

module WorkloadPaths
  class Path3030
    INDEX = 3030
    MODEL_OFFSETS = [147, 155, 185, 3, 161, 186, 135, 111, 5, 29, 81, 42].freeze
    SALT = 48685
    SHIFT = 14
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3030-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
