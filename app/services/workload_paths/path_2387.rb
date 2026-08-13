# frozen_string_literal: true

module WorkloadPaths
  class Path2387
    INDEX = 2387
    MODEL_OFFSETS = [163, 186, 45, 197, 139, 170, 91, 71, 114, 35, 24, 98].freeze
    SALT = 79022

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
