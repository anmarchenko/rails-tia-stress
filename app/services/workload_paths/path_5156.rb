# frozen_string_literal: true

module WorkloadPaths
  class Path5156
    INDEX = 5156
    MODEL_OFFSETS = [149, 46, 152, 170, 115, 71, 117, 118, 155, 131, 28].freeze
    SALT = 22104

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
