# frozen_string_literal: true

module WorkloadPaths
  class Path3120
    INDEX = 3120
    MODEL_OFFSETS = [162, 154, 190, 3, 156, 60, 150, 119].freeze
    SALT = 53861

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
