# frozen_string_literal: true

module WorkloadPaths
  class Path4537
    INDEX = 4537
    MODEL_OFFSETS = [70, 187, 99, 172, 156, 136, 102, 29].freeze
    SALT = 32558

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
