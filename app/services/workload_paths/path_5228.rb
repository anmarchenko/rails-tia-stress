# frozen_string_literal: true

module WorkloadPaths
  class Path5228
    INDEX = 5228
    MODEL_OFFSETS = [96, 8, 115, 102, 0, 27, 36].freeze
    SALT = 10092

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
