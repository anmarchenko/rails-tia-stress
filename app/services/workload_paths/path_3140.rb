# frozen_string_literal: true

module WorkloadPaths
  class Path3140
    INDEX = 3140
    MODEL_OFFSETS = [53, 78, 99, 172, 65, 76, 139, 48, 94].freeze
    SALT = 24038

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
