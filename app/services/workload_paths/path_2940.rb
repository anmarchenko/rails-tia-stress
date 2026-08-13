# frozen_string_literal: true

module WorkloadPaths
  class Path2940
    INDEX = 2940
    MODEL_OFFSETS = [115, 34, 196, 85, 143, 195, 139].freeze
    SALT = 27960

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
