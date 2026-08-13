# frozen_string_literal: true

module WorkloadPaths
  class Path4721
    INDEX = 4721
    MODEL_OFFSETS = [174, 107, 111, 114, 190, 42, 121, 69, 120, 138, 64].freeze
    SALT = 28822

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
