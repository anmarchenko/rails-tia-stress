# frozen_string_literal: true

module WorkloadPaths
  class Path6196
    INDEX = 6196
    MODEL_OFFSETS = [19, 145, 69, 15, 195, 26, 172, 44, 107, 135].freeze
    SALT = 15665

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
