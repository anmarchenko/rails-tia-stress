# frozen_string_literal: true

module WorkloadPaths
  class Path6429
    INDEX = 6429
    MODEL_OFFSETS = [118, 164, 61, 28].freeze
    SALT = 95510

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
