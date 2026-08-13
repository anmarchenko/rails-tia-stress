# frozen_string_literal: true

module WorkloadPaths
  class Path5361
    INDEX = 5361
    MODEL_OFFSETS = [19, 5, 186, 193, 160, 52, 51, 47, 174, 33].freeze
    SALT = 29399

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
