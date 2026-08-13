# frozen_string_literal: true

module WorkloadPaths
  class Path0131
    INDEX = 131
    MODEL_OFFSETS = [85, 195, 45, 10, 130, 170].freeze
    SALT = 30925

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
