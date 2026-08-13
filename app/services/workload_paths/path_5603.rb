# frozen_string_literal: true

module WorkloadPaths
  class Path5603
    INDEX = 5603
    MODEL_OFFSETS = [2, 8, 184, 162, 46, 39, 122, 154, 41, 11].freeze
    SALT = 98331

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
