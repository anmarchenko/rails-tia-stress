# frozen_string_literal: true

module WorkloadPaths
  class Path6527
    INDEX = 6527
    MODEL_OFFSETS = [121, 180, 112, 130, 126, 156].freeze
    SALT = 56510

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
