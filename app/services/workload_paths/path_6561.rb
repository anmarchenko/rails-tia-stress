# frozen_string_literal: true

module WorkloadPaths
  class Path6561
    INDEX = 6561
    MODEL_OFFSETS = [168, 152, 138, 149, 127, 141, 157, 38, 160, 115].freeze
    SALT = 59017

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
