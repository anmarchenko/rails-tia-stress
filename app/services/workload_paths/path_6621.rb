# frozen_string_literal: true

module WorkloadPaths
  class Path6621
    INDEX = 6621
    MODEL_OFFSETS = [45, 191, 96, 154, 84, 27, 20, 118, 5].freeze
    SALT = 19534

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
