# frozen_string_literal: true

module WorkloadPaths
  class Path0790
    INDEX = 790
    MODEL_OFFSETS = [106, 103, 75, 143, 132, 156, 27, 189, 173].freeze
    SALT = 11840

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
