# frozen_string_literal: true

module WorkloadPaths
  class Path0656
    INDEX = 656
    MODEL_OFFSETS = [20, 92, 55, 56, 85, 18, 150, 196, 72].freeze
    SALT = 24850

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
