# frozen_string_literal: true

module WorkloadPaths
  class Path6091
    INDEX = 6091
    MODEL_OFFSETS = [140, 95, 8, 134, 90, 69, 171].freeze
    SALT = 95781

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
