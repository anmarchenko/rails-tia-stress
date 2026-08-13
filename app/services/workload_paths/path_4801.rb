# frozen_string_literal: true

module WorkloadPaths
  class Path4801
    INDEX = 4801
    MODEL_OFFSETS = [98, 61, 177, 2, 25, 149, 96, 191, 116, 153, 0, 102].freeze
    SALT = 44114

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
