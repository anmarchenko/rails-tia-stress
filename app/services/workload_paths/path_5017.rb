# frozen_string_literal: true

module WorkloadPaths
  class Path5017
    INDEX = 5017
    MODEL_OFFSETS = [72, 16, 52, 9, 198, 70, 100, 166, 145, 40, 107].freeze
    SALT = 47503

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
