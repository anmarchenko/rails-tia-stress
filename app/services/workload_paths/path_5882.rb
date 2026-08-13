# frozen_string_literal: true

module WorkloadPaths
  class Path5882
    INDEX = 5882
    MODEL_OFFSETS = [9, 81, 183, 192, 62, 149, 3, 171].freeze
    SALT = 69119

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
