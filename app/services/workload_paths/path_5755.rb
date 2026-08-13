# frozen_string_literal: true

module WorkloadPaths
  class Path5755
    INDEX = 5755
    MODEL_OFFSETS = [171, 35, 154, 163, 12].freeze
    SALT = 19619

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
