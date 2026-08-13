# frozen_string_literal: true

module WorkloadPaths
  class Path0733
    INDEX = 733
    MODEL_OFFSETS = [81, 43, 190, 92, 132, 8].freeze
    SALT = 30833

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
