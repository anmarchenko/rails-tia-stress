# frozen_string_literal: true

module WorkloadPaths
  class Path1345
    INDEX = 1345
    MODEL_OFFSETS = [79, 159, 114, 23, 91, 121, 13, 57, 144, 22, 69].freeze
    SALT = 73490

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
