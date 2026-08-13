# frozen_string_literal: true

module WorkloadPaths
  class Path3026
    INDEX = 3026
    MODEL_OFFSETS = [117, 114, 66, 130, 91, 121, 170, 172, 25].freeze
    SALT = 79062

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
