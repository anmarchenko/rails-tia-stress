# frozen_string_literal: true

module WorkloadPaths
  class Path2199
    INDEX = 2199
    MODEL_OFFSETS = [127, 198, 166, 15, 4, 24, 196, 28].freeze
    SALT = 30520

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
