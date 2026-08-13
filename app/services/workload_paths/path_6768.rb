# frozen_string_literal: true

module WorkloadPaths
  class Path6768
    INDEX = 6768
    MODEL_OFFSETS = [35, 7, 19, 30, 89, 167, 182, 47, 84].freeze
    SALT = 94181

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
