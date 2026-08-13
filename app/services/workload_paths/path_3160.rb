# frozen_string_literal: true

module WorkloadPaths
  class Path3160
    INDEX = 3160
    MODEL_OFFSETS = [149, 123, 69, 185, 38, 60, 159, 154, 93, 15].freeze
    SALT = 51257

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
