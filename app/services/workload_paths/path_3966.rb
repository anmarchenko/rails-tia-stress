# frozen_string_literal: true

module WorkloadPaths
  class Path3966
    INDEX = 3966
    MODEL_OFFSETS = [142, 126, 113, 46, 117, 139, 157, 58, 165].freeze
    SALT = 52461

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
