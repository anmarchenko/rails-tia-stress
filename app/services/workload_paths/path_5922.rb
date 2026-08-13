# frozen_string_literal: true

module WorkloadPaths
  class Path5922
    INDEX = 5922
    MODEL_OFFSETS = [127, 57, 22, 177, 124, 93, 121].freeze
    SALT = 89874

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
