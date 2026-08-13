# frozen_string_literal: true

module WorkloadPaths
  class Path5791
    INDEX = 5791
    MODEL_OFFSETS = [162, 120, 156, 54, 57, 160, 190, 70, 47, 26].freeze
    SALT = 81766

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
