# frozen_string_literal: true

module WorkloadPaths
  class Path5016
    INDEX = 5016
    MODEL_OFFSETS = [97, 28, 114, 66, 75, 128, 160, 163, 15, 106, 56, 110].freeze
    SALT = 83184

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
