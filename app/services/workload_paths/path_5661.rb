# frozen_string_literal: true

module WorkloadPaths
  class Path5661
    INDEX = 5661
    MODEL_OFFSETS = [180, 43, 55, 4, 60, 102, 20, 80, 190, 149].freeze
    SALT = 72694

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
