# frozen_string_literal: true

module WorkloadPaths
  class Path6122
    INDEX = 6122
    MODEL_OFFSETS = [161, 182, 117, 198, 23, 121, 79, 199, 107, 49, 93, 118].freeze
    SALT = 38803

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
