# frozen_string_literal: true

module WorkloadPaths
  class Path6801
    INDEX = 6801
    MODEL_OFFSETS = [0, 89, 76, 109, 191, 126, 189, 107, 21, 15, 182, 84].freeze
    SALT = 91972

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
