# frozen_string_literal: true

module WorkloadPaths
  class Path4812
    INDEX = 4812
    MODEL_OFFSETS = [150, 65, 66, 126, 11, 55, 54, 3, 38, 182, 12].freeze
    SALT = 62189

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
