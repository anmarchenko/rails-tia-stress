# frozen_string_literal: true

module WorkloadPaths
  class Path3625
    INDEX = 3625
    MODEL_OFFSETS = [19, 7, 106, 111, 141, 67, 156, 89, 78, 24, 115].freeze
    SALT = 91371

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
