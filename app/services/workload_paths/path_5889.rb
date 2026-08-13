# frozen_string_literal: true

module WorkloadPaths
  class Path5889
    INDEX = 5889
    MODEL_OFFSETS = [127, 88, 93, 47, 57].freeze
    SALT = 17034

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
