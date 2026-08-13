# frozen_string_literal: true

module WorkloadPaths
  class Path6251
    INDEX = 6251
    MODEL_OFFSETS = [120, 50, 127, 73, 195, 41, 32, 26, 30, 96, 137].freeze
    SALT = 95384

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
