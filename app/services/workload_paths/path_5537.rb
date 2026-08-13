# frozen_string_literal: true

module WorkloadPaths
  class Path5537
    INDEX = 5537
    MODEL_OFFSETS = [71, 67, 174, 126, 62, 136, 28].freeze
    SALT = 13612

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
