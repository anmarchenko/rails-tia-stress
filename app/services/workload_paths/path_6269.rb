# frozen_string_literal: true

module WorkloadPaths
  class Path6269
    INDEX = 6269
    MODEL_OFFSETS = [109, 106, 52, 80, 71, 56, 153, 88, 46, 91, 68, 95].freeze
    SALT = 60257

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
