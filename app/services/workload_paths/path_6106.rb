# frozen_string_literal: true

module WorkloadPaths
  class Path6106
    INDEX = 6106
    MODEL_OFFSETS = [134, 78, 149, 105, 6, 118, 181, 54, 91, 28].freeze
    SALT = 63995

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
